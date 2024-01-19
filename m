From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] vesktop: 0.4.4 -> 1.5.0
Date: Fri, 19 Jan 2024 07:06:30 +0000
Message-ID: <281669.c1899877865@nixpkgs.nixlore.dev>
In-Reply-To: <281669@nixpkgs.nixlore.dev>
References: <281669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281669#issuecomment-1899877865
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the part that opens the update popup: https://github.com/Vencord/Vesktop/blob/fb40f4b42d441a466130e9883eec64d5c1cb7509/src/updater/main.ts#L95

A super easy patch would be to add
```diff
 export async function checkUpdates() {
+    return;
     if (Settings.store.checkUpdates === false) return;
```
and make Vesktop skip updates check, regardless of settings
