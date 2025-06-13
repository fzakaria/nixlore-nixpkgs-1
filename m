From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: init at 0.4.2
Date: Fri, 13 Jun 2025 19:48:56 +0000
Message-ID: <414556.rc2145985173@nixpkgs.nixlore.dev>
In-Reply-To: <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
References: <414556@nixpkgs.nixlore.dev> <414556.patch.231e7bf148b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414556#discussion_r2145985173
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''
> +    rm $out/bin/jsonschema

[nitpick] Use `rm -f $out/bin/jsonschema` to avoid a build failure if the file is ever absent.
```suggestion
    rm -f $out/bin/jsonschema
```
