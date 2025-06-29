From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 7.7.5
Date: Sun, 29 Jun 2025 04:49:35 +0000
Message-ID: <420698.c3016306023@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698#issuecomment-3016306023
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start Live Chat requires the `optional-dependencies`. I have tested it and it seem to work as it should. 

That being said, there is a bug (also present in the flatpak build) which prevent you from downloading the speech recognition model from the new Live Chat window. The workaround I found, is to click the microphone button in the main chat page, this will bring the download pop-up but this one will work.

But, currently, it will fail to build with `optional-dependencies` because of failing tests from `clldutils` (https://github.com/NixOS/nixpkgs/pull/420728 fixes it).

About the other features, I believe I successfully tested all of them, except for the camera picture attachment (I don't own a camera to test this).

To test the screenshot and camera attachment, you have to right click on the attachment button. 
The "Attach Screenshot" and "Attach Photo from Camera" will obviously only be shown if you have a vision model selected.
