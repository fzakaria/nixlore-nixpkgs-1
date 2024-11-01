From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sketchybar: switch to apple-sdk_15
Date: Fri, 01 Nov 2024 19:47:10 +0000
Message-ID: <352620.c2452490869@nixpkgs.nixlore.dev>
In-Reply-To: <352620@nixpkgs.nixlore.dev>
References: <352620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352620#issuecomment-2452490869
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If upstream use availability checks why do we need to set a minimum version?

Based on our other conversation, I thought the logic was basically "this should be built with the latest SDK available to get all features, but because they have code that relies on SDK 14 it can't be built by anything lower so that's the minimum we set" ? 

Does look like Felix sets a bunch of checks though https://github.com/search?q=repo%3AFelixKratz%2FSketchyBar%20__MAC_OS_X_VERSION_MAX_ALLOWED&type=code but I saw these https://github.com/search?q=repo%3AFelixKratz%2FSketchyBar%20__builtin_available(macOS%2014.0%2C%20*)&type=code that matched our reason for setting it to what was gonna compile but it must be fine if we hadn't been building it with a higher SDK before...
