From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahwm: switch lesstif to motif
Date: Fri, 13 Jun 2025 02:05:48 +0000
Message-ID: <414901.c2968758998@nixpkgs.nixlore.dev>
In-Reply-To: <414901@nixpkgs.nixlore.dev>
References: <414901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414901#issuecomment-2968758998
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I indentified the culprit as:
```c
    font = XLoadQueryFont(dpy, opt_font);
    if (!font)
        font = XLoadQueryFont(dpy, DEF_FONT);
    theight = font-> /* max_bounds. */ ascent + font-> /* max_bounds. */ descent + 2;   /*title height */
```

and setting `DEF_FONT` to `"fixed"` fix the crash. However, still nothing appear in the Xephyr window, and the shortcut to open the terminal does nothing (had to replace `DEF_CMD1` too)

... did that package ever worked?
