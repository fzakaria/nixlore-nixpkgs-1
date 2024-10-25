From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.powerdevil: Add ddcutil as build input
Date: Fri, 25 Oct 2024 22:05:35 +0000
Message-ID: <351250.c2438945173@nixpkgs.nixlore.dev>
In-Reply-To: <351250@nixpkgs.nixlore.dev>
References: <351250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351250#issuecomment-2438945173
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was proposed and closed not that long ago due to being unreliable, has anything changed? #325966

I was not aware it had been rejected previously, however compared to the first PR this does not force i2c on for plasma making it more opt-in on desktops.

As other distros seem to ship it this way already I do not expect any issues. There is also a `POWERDEVIL_NO_DDCUTIL` environment variable that can be set if one is really concerned.

That being said I took a quick look into ddcutil and it does not seem to bruteforce check every i2c bus as previously stated and instead checks up DRM when enumerating buses to identify monitors https://github.com/rockowitz/ddcutil/blob/2.1.5-dev/src/i2c/i2c_sys_drm_connector.c#L347-L386.
