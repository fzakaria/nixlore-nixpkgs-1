From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 15 Mar 2024 22:32:44 +0000
Message-ID: <294347.rc1526919965@nixpkgs.nixlore.dev>
In-Reply-To: <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1526919965
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -45,6 +45,10 @@ Release branch. Used to specify that a package is not going to receive updates t
>  
>  The package’s homepage. Example: `https://www.gnu.org/software/hello/manual/`
>  
> +### `repository` {#var-meta-repository}
> +
> +HTTP-browsable source tree of the package. Automatically set if the package uses a `fetchFrom*` fetcher for its `src`. Example: `https://github.com/forthy42/gforth`

Not every repository is HTTP(S)-browsable. 
Indeed [FTPs](http://ftp.freebsd.org/pub/FreeBSD/) were a very common thing some short time ago, and there are projects of [hosting forges on I2P networks](https://geti2p.net/pt-br/docs/applications/git).

Further, automatically filling this attribute is not a good idea. It should be explicitly set when desired.

```suggestion
Source repository of the package.

Examples:

- `https://git.savannah.gnu.org/git/gforth.git`
- `https://github.com/NixOS/nixops`
- `https://nest.pijul.com/pijul/pijul`
```
