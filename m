From: "wch" <wch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto on darwin is missing `bin/tools/` subdirectory and can't run Deno scripts
Date: Sun, 19 Nov 2023 05:52:31 +0000
Message-ID: <268427.c1817756513@nixpkgs.nixlore.dev>
In-Reply-To: <268427@nixpkgs.nixlore.dev>
References: <268427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268427#issuecomment-1817756513
X-GitHub-Login: wch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possible fix is to add this to the `preFixup`:

```
--prefix QUARTO_DENO : ${prev.deno}/bin/deno
```

This might be a cleaner solution.
