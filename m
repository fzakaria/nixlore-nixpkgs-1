From: "xscd" <xscd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Mon, 22 Jul 2024 22:10:13 +0000
Message-ID: <329015.c2243897181@nixpkgs.nixlore.dev>
In-Reply-To: <329015@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#issuecomment-2243897181
X-GitHub-Login: xscd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the pr. i have tested it and now i can see the target list when running `./result/bin/yt-dlp --list-impersonate-targets` however trying to download something doesn't work. probably related to what @squalus mentioned. 

`./result/bin/yt-dlp --impersonate chrome "https://sample-videos.com/video321/mp4/720/big_buck_bunny_720p_30mb.mp4"`

says:

```
[generic] Extracting URL: https://sample-videos.com/video321/mp4/720/big_buck_bunny_720p_30mb.mp4
[generic] big_buck_bunny_720p_30mb: Downloading webpage
ERROR: [generic] Unable to download webpage: Impersonating BrowserType.chrome124 is not supported (caused by TransportError('Impersonating BrowserType.chrome124 is not supported'))
```

(even if i give it a specific impersonate target like `Chrome-100` it still gives the same chrome124 error) 

should i open a new issue to replace og curl-impersonate with the fork one?
