From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `awesome` is missing inputs
Date: Sun, 28 Jan 2024 19:22:32 +0000
Message-ID: <284596.c1913696427@nixpkgs.nixlore.dev>
In-Reply-To: <284596@nixpkgs.nixlore.dev>
References: <284596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284596#issuecomment-1913696427
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar so I think this is what's happening:

quoting cmake's documentation:

> The following variables may be set upon return. Two sets of values exist: One for the common case (`<XXX> = <prefix>`) and another for the information pkg-config provides when called with the `--static` option (`<XXX> = <prefix>_STATIC`).

(https://cmake.org/cmake/help/latest/module/FindPkgConfig.html#command:pkg_check_modules)

if I enter the dev shell for awesome and run `pkg-config --libs glib-2.0`, it succeeds. but `pkg-config --static --libs glib-2.0` does produce the errors I saw.

I think the `<prefix>_STATIC` variables were not used, thus the build succeeds.
