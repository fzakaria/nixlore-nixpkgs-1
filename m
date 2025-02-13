From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Thu, 13 Feb 2025 22:36:33 +0000
Message-ID: <365726.c2657854293@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2657854293
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gmodena I'm currently running 24.11 unstable, but I recall switching to 24.11 stable and still running into the segmentation fault issue.  I should have probably mentioned earlier that I'm using KDE (currently 6.2.5) as my desktop environment instead of Gnome. 

The output of that  `env -i PATH="$PATH" strace flatpak run --command=sh --devel com.github.tchx84.Flatseal` command is really long, but the last message from that command suggest that it want's the gnome SDK
```
write(2, "\33[31m\33[1merror: \33[22m\33[0mruntime"..., 71error: runtime/org.gnome.Sdk/x86_64/47 not installed
) = 71
exit_group(1)                           = ?
+++ exited with 1 +++
```

If I remove `sweethome3d.application` and run that `env -i PATH="$PATH" strace flatpak run --command=sh --devel com.github.tchx84.Flatseal`, it still gives me that error above. However, I can still use `flatpak run com.github.tchx84.Flatseal` without any issues in that state. 

I tried to save the output of that command into a file, but the `>` or `| tee` options didn't work for me.
