From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Mon, 22 Apr 2024 20:38:09 +0000
Message-ID: <301039.rc1575332088@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1564613818@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1564613818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1575332088
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -202,6 +202,12 @@ merging is handled.
>  
>  :   A string. Multiple definitions are concatenated with a colon `":"`.
>  
> +`types.hexStr`
> +
> +:   A hexadecimal value represented as string. The type only allows lowercase

I agree half bytes are unnecessarily awkward, and I suspect they should not be allowed. If we don't allow them, we can call this a sequence of bytes in hexadecimal; no silly language, and no silly values.
If we do have a use case for odd numbers of hex digits *with* leading zeroes, then something like "hexadecimal string" sounds good to me.
