From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't add paths to XDG_DATA_DIRS before /run/current-system/sw/share
Date: Sat, 27 Jan 2024 21:38:37 +0000
Message-ID: <282076.c1913342711@nixpkgs.nixlore.dev>
In-Reply-To: <282076@nixpkgs.nixlore.dev>
References: <282076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282076#issuecomment-1913342711
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I  think `platformdirs.site_data_dir` returning a single path makes no sense with regards to [XDG basedir specification](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html):

> There is a set of preference ordered base directories relative to which data files should be searched. This set of directories is defined by the environment variable `$XDG_DATA_DIRS`.

The reason why wrappers prefix derivation’s own paths to environment variables is to make the derivations more hermetic. If global paths took precedence, apps would load possibly inconsistent global data.
