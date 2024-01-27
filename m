From: "ogoid" <ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Sat, 27 Jan 2024 18:42:48 +0000
Message-ID: <263108.c1913288991@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1913288991
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the patch file really necessary? The `/bin/quarto` script is using `QUARTO_DENO` env var if existent, so we could just modify the wrapper:

```
    wrapProgram $out/bin/quarto \
      --prefix QUARTO_DENO : ${deno}/bin/deno \
      --prefix QUARTO_PANDOC : ${pandoc}/bin/pandoc \
      ...
```
