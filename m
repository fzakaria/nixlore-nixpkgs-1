From: "sandipndev" <sandipndev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Wed, 08 Oct 2025 04:01:33 +0000
Message-ID: <389088.c3379482882@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-3379482882
X-GitHub-Login: sandipndev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hopped in this issue, finally this configuration in Nixos worked for me:
```nix
virtualisation = {
  containers.enable = true;
  podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true; # Required for containers under podman-compose to be able to talk to each other.
  };
};

users.users.<USERNAME> = { # replace `<USERNAME>` with the actual username

  # NOTICE THIS PART
  subUidRanges = [ { startUid = 100000; count = 65536; } ];
  subGidRanges = [ { startGid = 100000; count = 65536; } ];

  extraGroups = [
    "podman"
  ];
}
```
