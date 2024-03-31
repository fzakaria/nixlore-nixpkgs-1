From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Sun, 31 Mar 2024 05:12:13 +0000
Message-ID: <294988.rc1545547060@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1545547060
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,42 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
>  
>  ```nix
>  {
>    youtube-dl = with python3Packages; toPythonApplication youtube-dl;
>  }
>  ```
>  
> +##### New Method {#topythonapplication-function-new-method}

Feel like it's important to call this out to avoid people trying to migrate things to the new method just because they read it here.

```suggestion
New packages should avoid using the legacy method and prefer the new method.
Existing packages that already use the legacy method shouldn't be migrated to the new method to prevent changing its [override](#sec-pkg-override) interface.

##### New Method {#topythonapplication-function-new-method}
```
