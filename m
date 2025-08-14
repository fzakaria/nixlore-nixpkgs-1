From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] archaeology: init at 1.4
Date: Thu, 14 Aug 2025 15:02:53 +0000
Message-ID: <371294.c3188784621@nixpkgs.nixlore.dev>
In-Reply-To: <371294@nixpkgs.nixlore.dev>
References: <371294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371294#issuecomment-3188784621
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would look into if it is possible to disable the auto-update service

If you mean the app's update check, it can be disabled manually in the settings. It saves it as a user default under the `com.mothersruin.Archaeology` domain, which wouldn't be able to be managed without runtime configuration (aka NixOS/home-manager module).

https://github.com/user-attachments/assets/e3d9901f-184f-4d06-8af2-49096ef56723

Also it's simply a check. If an update is available, it directs users to the website to download the update. [MRS apps do not update themselves.](https://www.mothersruin.com/software/Archaeology/faq.html#auto-update)

(Technically it's possible to remove the `MRSUpdateCheckerDownloadPageURL` from the app's `Info.plist`. But since it's signed, this would invalidate its signature, and personally I don't think it's worth to resign the app just to disable the update check. It would also need to be resigned in a way to preserve its App Sandbox entitlements, which are normally lost when removing the code signature.)
