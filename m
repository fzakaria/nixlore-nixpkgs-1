From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Mon, 12 Oct 2026 12:53:18 +0000
Message-ID: <367739.c6124654172@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-6124654172
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For URLs like `"mhttps://github.com/eslint/eslint/releases/tag/${finalAttrs.src.tag}`, your proposed code is not correct: it has to be a tag; a rev will not work.

In this case, adding `changelog` conditionally would solve the problem:

```nix
{
  meta = {
    ${if finalAttrs.src.tag or null != null then "changelog" else null} = "https://github.com/eslint/eslint/releases/tag/${finalAttrs.src.tag}";
  };
}
```
