From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 18:33:47 +0000
Message-ID: <368631.rc1899724563@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899636461@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899636461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899724563
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -1,63 +1,63 @@
> [...]
> +        "x86_64-darwin" = fetchArtifact {
> +          filename = "Spotube-macos-universal.dmg";
> +          hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
> +        };
> +        "aarch64-darwin" = fetchArtifact {
> +          filename = "Spotube-macos-universal.dmg";
> +          hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
> +        };



```
sources =
    let
      fetchArtifact =
        { filename, hash }:
        fetchurl {
          url = "https://github.com/KRTirtho/spotube/releases/download/v${version}/${filename}";
          inherit hash;
        };
    in
    {
      "aarch64-linux" = fetchArtifact {
        filename = "Spotube-linux-aarch64.deb";
        hash = "sha256-KBuUAgUU6c/rBkkbpYjSarzckIoi+gRtCkumvtaoras=";
      };
      "x86_64-linux" = fetchArtifact {
        filename = "Spotube-linux-x86_64.deb";
        hash = "sha256-vzzK3csyKYP6fKKIoysziBsc2tqrg5LXS/6KoXBtNVI=";
      };
      "x86_64-darwin" = fetchArtifact {
        filename = "Spotube-macos-universal.dmg";
        hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
      };
      "aarch64-darwin" = fetchArtifact {
        filename = "Spotube-macos-universal.dmg";
        hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
      };
    };

  src = sources.${stdenv.hostPlatform.system};
```

```
linux = stdenv.mkDerivation {
  ...
  passthru = { inherit sources; }
  ...
};
darwin = stdenv.mkDerivation {
  ...
  passthru = { inherit sources; }
  ...
};
```

have some way to test this passthru before I push?
