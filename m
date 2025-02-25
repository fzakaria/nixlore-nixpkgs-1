From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kargo: init at 1.3.0
Date: Tue, 25 Feb 2025 22:05:55 +0000
Message-ID: <385092.rc1970609135@nixpkgs.nixlore.dev>
In-Reply-To: <385092.patch.9aaeb818d370@nixpkgs.nixlore.dev>
References: <385092@nixpkgs.nixlore.dev> <385092.patch.9aaeb818d370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385092#discussion_r1970609135
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kargo/package.nix b/pkgs/by-name/ka/kargo/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ldflags =
> +    let
> +      package_url = "github.com/akuity/kargo/internal/version";
> +    in
> +    [
> +      "-s"
> +      "-w"
> +      "-X ${package_url}.version=${src.rev}"

```suggestion
      "-X ${package_url}.version=${version}"
```
`src.rev` would be generated as `refs/tags/${src.tag}`
