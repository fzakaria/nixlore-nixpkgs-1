From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vesktop
Date: Wed, 06 Mar 2024 07:48:09 +0000
Message-ID: <293083.c1980269512@nixpkgs.nixlore.dev>
In-Reply-To: <293083@nixpkgs.nixlore.dev>
References: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083#issuecomment-1980269512
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this is a _very_ well known issue ([privatenumber/tsx#421](https://github.com/privatenumber/tsx/issues/421)). What is curious to me is that, it appears that Vesktop already uses tsx 4.7.0, and shouldn't be affected by this at all... 🤔 Unstable also works, which means there is a diff somewhere between 23.11 and unstable that's breaking this build

From what I'm seeing, The upgrade to Node v18.19 merged into nixos 23.11 causes this issue. I saw this thread about this exact issue here: https://github.com/nuxt/devtools/pull/606, and they have stated that upgrading tsx to above v4.6.1 fixes it. [Vesktop 0.4.3 uses tsx v3.13](https://github.com/Vencord/Vesktop/blob/b24535483eba9b099e739ce59838664e3660e215/pnpm-lock.yaml). I couldn't find the Vesktop tag 0.4.4 in their repo oddly enough. What version is this derivation actually downloading then?
