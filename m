From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Restic_service_doesn=E2=80=99t_use_security_wrapper_binary?=
Date: Sun, 22 Dec 2024 16:07:53 +0000
Message-ID: <341999.c2558504576@nixpkgs.nixlore.dev>
In-Reply-To: <341999@nixpkgs.nixlore.dev>
References: <341999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341999#issuecomment-2558504576
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following appears to do the trick:

```nix
users.groups.restic = {};
users.users.restic = {
  isSystemUser = true;
  group = "restic";
};
security.wrappers.restic = {
  source = "${pkgs.restic}/bin/restic";
  owner = "restic";
  group = "restic";
  permissions = "u=rwx,g=,o=";
  capabilities = "cap_dac_read_search=+ep";
};
services.restic.backups.foo = {
  # ...
  user = "restic";
  package = pkgs.writeShellScriptBin "restic" ''
    exec /run/wrappers/bin/restic "$@"
  '';    
};
```

But it would still be nice to support this as a first-class feature IMHO.
