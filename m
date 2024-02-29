From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 14:03:32 +0000
Message-ID: <292333.c1971212762@nixpkgs.nixlore.dev>
In-Reply-To: <292333@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#issuecomment-1971212762
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, the program fails to start on my end. `strace` indicates that it can't find the applicable socket:
>
> Is that in a service?

No, I'm running directly from the terminal. No GUI opens, and the output is as follows:

```
$ result/bin/lan-mouse
[2024-02-29T14:00:36Z WARN  lan_mouse::config] /home/user/.config/lan-mouse/config.toml: No such file or directory (os error 2)
[2024-02-29T14:00:36Z WARN  lan_mouse::config] Continuing without config file ...
[2024-02-29T14:00:36Z WARN  lan_mouse::config] /home/user/.config/lan-mouse/config.toml: No such file or directory (os error 2)
[2024-02-29T14:00:36Z WARN  lan_mouse::config] Continuing without config file ...
[2024-02-29T14:00:36Z INFO  lan_mouse] Press Ctrl+Alt+Shift+Super to release the mouse
[2024-02-29T14:00:36Z INFO  lan_mouse::consumer] using wlroots event consumer
[2024-02-29T14:00:36Z INFO  lan_mouse::producer] libei event producer not available: not implemented
[2024-02-29T14:00:36Z INFO  lan_mouse::producer] using layer-shell event producer
[2024-02-29T14:00:36Z ERROR lan_mouse] io error: No such file or directory (os error 2)
```

And I tested this with the gtk wrapper.
