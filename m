From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Sat, 30 Nov 2024 20:58:27 +0000
Message-ID: <359898.rc1864543016@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1862791811@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1862791811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1864543016
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,52 +306,65 @@ in
> [...]
> +    :::{.note}
> +    `awoo.nix` can get `owo` (as an attrset) in input, but not `uwu` directly.
> +    :::
> +    :::{.warning}
> +    As of now, `lib.packagesFromDirectoryRecursive` cannot create nested scopes for sub-directories.
> +
> +    In this example, a file `owo/bonk.nix` cannot expect `uwu` (from the same sub-directory) as a direct parameter.
> +    :::

@hsjobeki  The note and warnings are indeed nested inside the example.

@fricklerhandwerk I had indeed built the documentation without error (or warning), as per the checklist in the PR's description.  However, checking the output as rendered by my browser, the warning is shown outside the example block:
![screenshot showing the issue in question](https://github.com/user-attachments/assets/7b0ac4b8-a0a7-498b-8dae-9839447777ae)

I could just pull the warning out of the examples, as it seems important-enough to show even if the user does not unfurl the scope-related example.  Furthermore, the warning would Soon™ be removed by #359984, so it's probably not worth splitting hairs over.
