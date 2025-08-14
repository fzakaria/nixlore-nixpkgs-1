From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: init at 0.4.0-beta-release
Date: Thu, 14 Aug 2025 08:22:21 +0000
Message-ID: <419484.rc2275857255@nixpkgs.nixlore.dev>
In-Reply-To: <419484.patch.8d0984def2c9@nixpkgs.nixlore.dev>
References: <419484@nixpkgs.nixlore.dev> <419484.patch.8d0984def2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419484#discussion_r2275857255
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  postPatch = ''
> +    cp -r ${finalAttrs.sshwifty-ui}/lib/node_modules/sshwifty-ui/* .
> +  '';
> +
> +  vendorHash = "sha256-tmbAsN0T1rXGvLWlx7c7AKnq4dquSPmfjaRxn3+ve+k=";
> +
> +  ldflags = [
> +    "-s -w -X github.com/nirui/sshwifty/application.version=${finalAttrs.version}"

I would recommend to isolate each flag in its individual string.
Also, you can omit the `-w` flag as it is implied by the `-s` flag (https://tip.golang.org/doc/go1.22#linker).
