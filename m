From: "cipherboy" <cipherboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.0
Date: Mon, 09 Sep 2024 18:18:30 +0000
Message-ID: <334485.rc1750725753@nixpkgs.nixlore.dev>
In-Reply-To: <334485.patch.dd8885c36fb1@nixpkgs.nixlore.dev>
References: <334485@nixpkgs.nixlore.dev> <334485.patch.dd8885c36fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334485#discussion_r1750725753
X-GitHub-Login: cipherboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "openbao"
> +    "bao"
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/openbao/openbao/version.GitCommit=${src.rev}"

As a note, I think you're short two more flags:

- `-X github.com/openbao/openbao/version.fullVersion=...`
- `-X github.com/openbao/openbao/version.BuildDate=...`

You could probably compute build date from the commit date if you want ([we use the build's actual date upstream](https://github.com/openbao/openbao/blob/main/.goreleaser-template.yaml#L29)).

hth!
