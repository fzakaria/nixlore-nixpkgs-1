From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 08:29:32 +0000
Message-ID: <277661.c1872851200@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1872851200
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm, very peculiar. You can use the config to switch to uinput mode. And that will work sans dual sense features

Check dmesg to verify that the controllers are loaded properly by the driver. When the driver is properly loaded this fixes the mappings on games that do not support the hid api (and steam without hidraw access EDIT: Not steam it seems)

Then check that you can see led settings under controller calibration and l4/l5 below the controller in the tester. This means that steam can load the hidraw node of the controller.


I have had the issue you're describing on apps that do not load the hidraw node when the playstation driver is not loaded, because the original Linux driver does not map the edge properly. But maybe it's a new steam bug we need to resolve.
