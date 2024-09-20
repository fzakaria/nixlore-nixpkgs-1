From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 12:24:35 +0000
Message-ID: <343169.c2363605194@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2363605194
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Redhawk18 what issues are you running into? I exclusively use Sunshine with AMD + VAAPI -- works out of the box with the [module](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=sunshine). These are the log lines I see at startup.

```
[2024:09:20:07:16:19]: Info: 
[2024:09:20:07:16:19]: Info: // Ignore any errors mentioned above, they are not relevant. //
[2024:09:20:07:16:19]: Info: 
[2024:09:20:07:16:19]: Info: Found H.264 encoder: h264_vaapi [vaapi]
[2024:09:20:07:16:19]: Info: Found HEVC encoder: hevc_vaapi [vaapi]
[2024:09:20:07:16:19]: Info: Found AV1 encoder: av1_vaapi [vaapi]
[2024:09:20:07:16:19]: Info: Configuration UI available at [https://localhost:47990]
[2024:09:20:07:16:19]: Info: Adding avahi service Sunshine
[2024:09:20:07:16:20]: Info: Avahi service Sunshine successfully established.
```

For what it's worth, the module should not be required -- if I remember correctly `CAP_SYS_ADMIN` may be required for Wayland, but I think it worked using VAAPI on xorg without it.

Certainly possible that there could be some idiosyncrasy of my config that makes this work, but would be surprised -- running Plasma 6 on Wayland, nothing too weird.
