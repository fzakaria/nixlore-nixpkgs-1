From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Sun, 17 Nov 2024 17:43:30 +0000
Message-ID: <356023.rc1845547465@nixpkgs.nixlore.dev>
In-Reply-To: <356023@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1845547465
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/parallel.nix b/ci/parallel.nix
> @@ -0,0 +1,63 @@
> [...]
> +  systems,
> +  myChunk,
> +  numChunks,
> +  attrPathFile,
> +}:
> +
> +let
> +  attrPaths = builtins.fromJSON (builtins.readFile attrPathFile);

```suggestion
  attrPaths = lib.importJSON attrPathFile;
```
