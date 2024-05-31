From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson2env: add tests
Date: Fri, 31 May 2024 04:24:34 +0000
Message-ID: <316029.rc1621688192@nixpkgs.nixlore.dev>
In-Reply-To: <316029.patch.0c66b01048e2@nixpkgs.nixlore.dev>
References: <316029@nixpkgs.nixlore.dev> <316029.patch.0c66b01048e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316029#discussion_r1621688192
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ejson2env/test-decryption.nix b/pkgs/tools/admin/ejson2env/test-decryption.nix
> @@ -0,0 +1,17 @@
> [...]
> +    {
> +      "_public_key": "349a0e027725db0693cf0505344c5104807d38fb398cd4597029dccc8d0d8711",
> +      "environment": {
> +        "foo": "EJ[1:7oqIDkyXLro12rcrg7/psjK5Qcfuw5FRquvfBaRUBic=:OTtncVl0wT4U6UWdxoaCGBRnM2WzGnV3:1FiIgHYT5U6MjFN8IUU83T1fzQ==]"
> +      }
> +    }
> +EOF
> +  response="$(echo "ff34961809e9d7a0ae20b9d09e5d8630c8d4924cef19cdb5385916b9be019954" | ${ejson2env}/bin/ejson2env --key-from-stdin $TMP/abc.ejson)"

```suggestion
  response="$(echo "ff34961809e9d7a0ae20b9d09e5d8630c8d4924cef19cdb5385916b9be019954" | ejson2env --key-from-stdin $TMP/abc.ejson)"
```
