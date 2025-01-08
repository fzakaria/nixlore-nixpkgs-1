From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Wed, 08 Jan 2025 17:57:16 +0000
Message-ID: <365690.rc1907583017@nixpkgs.nixlore.dev>
In-Reply-To: <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1907583017
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildGoModule rec {
> +  pname = "amazon-ec2-metadata-mock";
> +  version = "1.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "amazon-ec2-metadata-mock";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
The tag parameter was recently added to make this shorter.

LGTM otherwise.
