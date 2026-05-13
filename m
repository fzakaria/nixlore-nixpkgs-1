From: "bbaserdem" <bbaserdem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Wed, 13 May 2026 20:31:43 +0000
Message-ID: <338485.c4444976428@nixpkgs.nixlore.dev>
In-Reply-To: <338485@nixpkgs.nixlore.dev>
References: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485#issuecomment-4444976428
X-GitHub-Login: bbaserdem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to do something that doesn't change the nixos os default users implementation, I prefer one users group to each user gets their own group. So what I opted to do is add the capabilities to the systemd service, and set ACL access through tmpfiles. What I do is, for users that will be using syncthing, they are added to the syncthing group. Then I have this in my os config;

```
systemd = {
  # https://github.com/NixOS/nixpkgs/issues/338485
  # By default, nixos module doesn't have permissions for ownership change
  # This should allow the service to do ownership change though
  services.syncthing.serviceConfig = {
    # Add these capabilities
    AmbientCapabilities = [
      "CAP_CHOWN"
      "CAP_FOWNER"
    ];
    # Disable user sandboxing, or file ownership won't work
    PrivateUsers = lib.mkForce false;
  };

  # ACL provisioning to home directory
  tmpfiles.settings."10-syncthing-data"."${config.services.syncthing.dataDir}" = {
    # Set root directory ownership to syncthing
    d = {
      user = config.services.syncthing.user;
      group = config.services.syncthing.group;
      mode = "0750";
    };
    # Provision ACL access to the entire tree
    "A+".argument = "u:${config.services.syncthing.user}:rwX,m::rwX";
    "a+".argument = "d:u:${config.services.syncthing.user}:rwx,d:m::rwx";
  };
};
```

Then each user using the syncthing gets their own subfolder folder inside the syncthing home, with ownership set to that user; but syncthing can still read/write with ACL. This way, when copyownershipfromparent is set, the file ownership should be properly set per user, without blocking syncthing read/write access.

```
# This module is produced by the function that takes in the arguments
{
  user,
  alias ? user,
  rootDir ? (capitalize alias),
  group ? "users",
  ...
}: ({config, ...}: let
  syncUser = config.services.syncthing.user;
  syncDir = "${config.services.syncthing.dataDir}";
  targetDir = "${syncDir}/${config.local.syncthing.userDirs.${user} or rootDir}";
in {
  systemd.tmpfiles.settings."30-syncthing-${user}" = {
    # Let the real user traverse the Syncthing home
    "${syncDir}" = {
      "a+".argument = "u:${user}:--x";
    };
    # The user's container directory in syncthing home
    "${targetDir}" = {
      d = {
        inherit group user;
        mode = "0750";
      };
      # Allow syncthing access this user-owned subtree.
      "a+".argument = "u:${syncUser}:rwx,d:u:${syncUser}:rwx,m::rwx,d:m::rwx";
    };
  };
})
```

Haven't tested this yet, I'm reinstalling my NixOS system. But this ideally should work. The only missing step here is that user has to be added to the syncthing group; and all sync folders should match. But this should avoid any manual steps to make things work.
