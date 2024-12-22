From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4-mono : dotnet-sdk_6 is EOL (marked insecure)
Date: Sun, 22 Dec 2024 17:49:51 +0000
Message-ID: <365975.c2558535876@nixpkgs.nixlore.dev>
In-Reply-To: <365975@nixpkgs.nixlore.dev>
References: <365975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365975#issuecomment-2558535876
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess technically it's EOL, but it's hard to imagine the reference assemblies ever causing a security issue.  Cc: @GGG-KILLER since we discussed this in the past.

I guess we could add a mechanism to exclude those from the insecure packages, but it'd be rather annoying.

> One option would be to just add them to the lock file:
> 
> ```
> diff --git a/pkgs/by-name/go/godot_4/deps.json b/pkgs/by-name/go/godot_4/deps.json
> index fbd5eccc024a..b1a4b925a867 100644
> --- a/pkgs/by-name/go/godot_4/deps.json
> +++ b/pkgs/by-name/go/godot_4/deps.json
> @@ -29,6 +29,11 @@
>      "version": "1.0.9",
>      "hash": "sha256-7c5TRZ594tr1Fj5fNiXtPI0pcBuyX/3eU4x+it6Yzew="
>    },
> +  {
> +    "pname": "Microsoft.AspNetCore.App.Ref",
> +    "version": "6.0.36",
> +    "hash": "sha256-9jDkWbjw/nd8yqdzVTagCuqr6owJ/DUMi4BlUZT4hWU="
> +  },
>    {
>      "pname": "Microsoft.Bcl.AsyncInterfaces",
>      "version": "1.1.1",
> @@ -224,6 +229,11 @@
>      "version": "17.7.1",
>      "hash": "sha256-ySyNpRodd6R6qKnGrgwLYaiHZga2GL0fQARrYGIFa6k="
>    },
> +  {
> +    "pname": "Microsoft.NETCore.App.Ref",
> +    "version": "6.0.36",
> +    "hash": "sha256-9LZgVoIFF8qNyUu8kdJrYGLutMF/cL2K82HN2ywwlx8="
> +  },
>    {
>      "pname": "Microsoft.NETCore.Platforms",
>      "version": "1.0.1",
> ```

It certainly would be an option, however, it'd be overwritten on the next `fetch-deps` run.
Maybe manually add the `fetchNuGet` calls to `buildInputs` instead?
