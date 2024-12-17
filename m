From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Xfce 4.20
Date: Tue, 17 Dec 2024 00:43:13 +0000
Message-ID: <353048.c2547262513@nixpkgs.nixlore.dev>
In-Reply-To: <353048@nixpkgs.nixlore.dev>
References: <353048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353048#issuecomment-2547262513
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all for testing!

> It seems that the workspace background settings got broken...

I cannot reproduce the issue yet, but yeah https://gitlab.xfce.org/xfce/xfdesktop/-/issues/294 provides good idea on how to debug this, i.e. monitor xfconf changes with `xfconf-query -c xfce4-desktop -mv`, start xfdesktop with debug message enabled `xfdesktop -e`, ... and probably patch xfdesktop with `g_info`s and figure out whether there is a `single_workspace` that is `false` for you :sweat_drops:
