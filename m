From: "lVentus" <lVentus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNote crash
Date: Tue, 21 May 2024 15:03:38 +0000
Message-ID: <313375.c2122843976@nixpkgs.nixlore.dev>
In-Reply-To: <313375@nixpkgs.nixlore.dev>
References: <313375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313375#issuecomment-2122843976
X-GitHub-Login: lVentus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I just found gtk part is not a problem. I got my pen out of charge, so I tested with mouse. It didn't crash. I can do everything. but with a pen, it may crash, when I just click some menu buttons. So it should be a stylus problem?
> 
> That's good to know it works with mouse. Does it crash when you try to use the side buttons on the stylus, or it even crashes when you're drawing and "left clicking" with the stylus? What tablet driver do you use and what's the model of your tablet?
> 
> I'm trying it with open tablet driver using a veikk s640, drawing, selecting, clicking on buttons work with the stylus for me. Side buttons don't do anything, but that means it doesn't crash.

Yes, it crash when I just draw or left cliking. side button doesn't do anything.
I am using a surface pro 8. with surface. And driver should be IPTSd.
With xournalpp it works perfect. 

I just found, as long as I have used stylus, then I change tool or use a mouse, it will immediately crash, 
with this log:
`Segmentation fault (core dumped)`

so according two the  other two logs,
```
(rnote:3687): Gtk-WARNING **: 11:42:05.842: Allocating size to RnAppWindow 0x55ab188290a0 without calling gtk_widget_measure(). How does the code know the size to allocate?

(rnote:3687): Gtk-WARNING **: 11:42:06.018: Allocating size to RnAppWindow 0x55ab188290a0 without calling gtk_widget_measure(). How does the code know the size to allocate?
```
 it seems that, it didn't allocate memory correctly, and using a stylus will cause memory overflow?
