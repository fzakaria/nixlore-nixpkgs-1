From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Mon, 28 Apr 2025 17:21:45 +0000
Message-ID: <402318.c2835958249@nixpkgs.nixlore.dev>
In-Reply-To: <402318@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2835958249
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit hacky of a work around but I was able to get `yazi` to use the patched `file` using [`YAZI_FILE_ONE`](https://yazi-rs.github.io/docs/installation/#windows) (a variable made for windows). I can confirm that this patch will fix zip recognition for `yazi`.

```nix
nixpkgs.overlays = [
  (self: super: {
    file-patched = super.file.overrideAttrs (old: {
      patches = old.patches or [ ] ++ [
        (super.fetchpatch {
          url = "https://raw.githubusercontent.com/NixOS/nixpkgs/ae7f8403e0552fababb2110bea2e436283230282/pkgs/tools/misc/file/PR-571-jschleus-Some-zip-files-are-misclassified-as-data.patch";
          hash = "sha256-RVrL7P0Riu3hiLsVvGoGNsJctDplxaF7t+wW/zezdUg=";
        })
      ];
    });
  })
];
environment.systemPackages = [ pkgs.file-patched ];
environment.sessionVariables = {
  YAZI_FILE_ONE = "${lib.getExe pkgs.file-patched}";
};
