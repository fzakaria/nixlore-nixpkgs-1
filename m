From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init toSentenceCase
Date: Wed, 19 Feb 2025 10:23:00 +0000
Message-ID: <381802.rc1961384364@nixpkgs.nixlore.dev>
In-Reply-To: <381802.patch.b109863c255f@nixpkgs.nixlore.dev>
References: <381802@nixpkgs.nixlore.dev> <381802.patch.b109863c255f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381802#discussion_r1961384364
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -678,6 +678,11 @@ runTests {
>      ("%20%3F%26%3D%23%2B%25%21%3C%3E%23%22%7B%7D%7C%5C%5E%5B%5D%60%09%3A%2F%40%24%27%28%29%2A%2C%3B" == strings.escapeURL " ?&=#+%!<>#\"{}|\\^[]`\t:/@$'()*,;")
>    ];
> 
> +  testToSentenceCase = {
> +    expr = strings.toSentenceCase "hello world";
> +    expected = "Hello world";
> +  };
> +

You could add another test for when the value is a `path`
That behavior is kind of undefined if we don't add a test for it. With your curent implementation paths are automatically converted into strings which triggers a store import.

You might want to use `lib.isString` to prevent suprises.
