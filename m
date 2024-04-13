From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livi: init at 0.0.6
Date: Sat, 13 Apr 2024 11:18:48 +0000
Message-ID: <295711.c2053617255@nixpkgs.nixlore.dev>
In-Reply-To: <295711@nixpkgs.nixlore.dev>
References: <295711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295711#issuecomment-2053617255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have an issue with this packages. It requires gstreamer on runtime. I assumed adding gst_all_1 packages to buildInputs would fix that. But It seems like that's not the case. If I create a shell with livi, it can't find gst elements. Do I need to do anything specific to include gst in the derivation?

Oh you forgot to add `wrapGAppsHook4` to `nativeBuildInputs`. Gstreamer packages add `$GST_PLUGIN_SYSTEM_PATH_1_0` but don't create a wrapper themselves. `wrapGAppsHook4` can handle it for you. If you use other wrappers, you have to manually append it. 

> I thought it should be better if a user of the app becomes the maintainer. That being said, I'm ok with maintaining it myself too.

That's not the case. Just others will ping you for issues and build failures, and you can deal with automatic updates yourself.
