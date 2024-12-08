From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 05:41:11 +0000
Message-ID: <362278.rc1874619832@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.1cd951696955@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.1cd951696955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874619832
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/deps.json b/pkgs/applications/audio/openutau/deps.json
> @@ -0,0 +1,1207 @@
> +[
> +  {
> +    "pname": "AsyncIO",
> +    "version": "0.1.69",
> +    "hash": "sha256-JQKq/U71NQTfPuUqj7z5bALe+d7G1o3GcI8kvVDxy6o="
> +  },

I haven't measured how this impacts filesize or git object size.

Just looking at line count though, the lockfiles are 5x longer. So a lockfile that had ~200 lines is now ~1000 lines.

Personally, I don't see this as an issue. Especially if actual filesize is relatively unaffected.

But it should probably be discussed at least: Do we want "normal" pretty formatting or do we want one line per package?
