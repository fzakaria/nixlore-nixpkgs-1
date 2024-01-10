From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] likwid: init at 5.3.0
Date: Wed, 10 Jan 2024 12:49:18 +0000
Message-ID: <280017.c1884790680@nixpkgs.nixlore.dev>
In-Reply-To: <280017@nixpkgs.nixlore.dev>
References: <280017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280017#issuecomment-1884790680
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for the quick and constructive review. I fail to understand the following point:
> Instead of heavy patching, it is easier to put coreutils and gnugrep as buildInputs.

The source code to be patched is as follows:
~~~
    char cmd[1024] = "cat /proc/cpuinfo | grep \"processor\" | sort -u | wc -l";
    char buff[1024];
    if ( !(fpipe = popen(cmd,"r")) )
~~~

How is putting `grep` in the `buildInputs` supposed to help?

The other line is this one: https://github.com/RRZE-HPC/likwid/blob/v5.3.0/src/access-daemon/accessDaemon.c#L222
