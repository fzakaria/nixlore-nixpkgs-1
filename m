From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 16 Jan 2024 02:02:49 +0000
Message-ID: <279285.r1822412964@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#pullrequestreview-1822412964
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Do you think it would be better to just add Java to PATH, or patch the wrapper to not even search PATH and JAVA_PATH, but instead just use the jdk we provide?

That seems like a good idea!

> PS Do you think we should add a symlink from jdt-language-server to jdtls to help with backwards compat?

The main issue I see with that is it might cause a more confusing issue for the user, since it will continue run, but the behaviour will be slightly different. For example `JAVA_OPTS` won't work properly. You could write a wrapper that converts `JAVA_OPTS` to `--jvm-arg`, and if that is the only incompatible change, then that would make it a seamless change for users.
