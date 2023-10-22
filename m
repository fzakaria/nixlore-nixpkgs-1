From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Sun, 22 Oct 2023 14:43:00 +0000
Message-ID: <262704.c1774113390@nixpkgs.nixlore.dev>
In-Reply-To: <262704@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#issuecomment-1774113390
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Oct 22, 2023 at 05:08:36AM -0700, Aaron Andersen wrote:
> i didn't know this addon exists! it's been really annoying not being
> able to send videos to `kodi` because of issues with the youtube
> addon... so this is great!
> 
> what do you think about us patching this to include our own `yt-dlp`
> library?

I also wondered whether we want to do that. The biggest downside I can
see is that it would make versioning a bit of a funny thing: sendtokodi
has an automated daily workflow that updates the embedded youtube-dl and
yt-dlp versions to the respective `master` branches. And for every such
new version it will automatically tag a new release.

If we patched that the minor releases essentially become pointless,
which isn't all that big of a deal. But the result would almost always
be less up-to-date than if we didn't patch it. On the other hand, it
would allow users to also override these dependencies to use their own
ones.

As you can see I'm a bit torn myself.
