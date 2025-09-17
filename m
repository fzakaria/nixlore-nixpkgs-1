From: "Architect423" <Architect423@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: 25.01 -> 25.08, mlt: 7.30 -> 7.32, fix mlt-qt6 in shotcut
Date: Wed, 17 Sep 2025 21:30:53 +0000
Message-ID: <421788.c3304625750@nixpkgs.nixlore.dev>
In-Reply-To: <421788@nixpkgs.nixlore.dev>
References: <421788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421788#issuecomment-3304625750
X-GitHub-Login: Architect423
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using Shotcut 25.01.25 on Unstable. 

I was unable to create any simple text filters, and rich text filters are absent from the filter list. I infer this may be related to #420054 which I also experienced. 

#420054 can be worked around by using ffmpeg to convert the image to a looped video. Example:

`ffmpeg -loop 1 -i dt_far_resized.png -c:v libx264 -t 5 -pix_fmt yuv420p -vf "format=yuv420p" dt_far_resized_video.mp4`

I ran:

`nix run github:woffs/nixpkgs/shotcut-25.05#shotcut`

This version allowed me to create text filters and the absent filters were present.

I also tested the ability to drag .png files onto the timeline. That is fixed as well.

Great work thank you @woffs
