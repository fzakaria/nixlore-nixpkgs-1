From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow specifying FirewallMark mask
Date: Thu, 25 Jul 2024 22:26:04 +0000
Message-ID: <329262.c2251503414@nixpkgs.nixlore.dev>
In-Reply-To: <329262@nixpkgs.nixlore.dev>
References: <329262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329262#issuecomment-2251503414
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'll update the PR tomorrow. I actually thought about it, but since the the manpage doesn't explicitly mention that it's supported and I didn't need it at the time, I assumed it is not.
Thanks for the review. :-)
-------- Original Message --------On 24/07/2024 23:48, André Vitor de Lima Matos  wrote:
@andrevmatos commented on this pull request.

In nixos/lib/systemd-lib.nix:
> @@ -156,6 +160,23 @@ in rec {
     optional (attr ? ${name} && !(((isInt attr.${name} || isFloat attr.${name}) && min <= attr.${name} && max >= attr.${name}) || elem attr.${name} values))
       "Systemd ${group} field `${name}' is not a value in range [${toString min},${toString max}], or one of ${toString values}";

+  assertRangeWithOptionalMask = name: min: max: group: attr:
+    if (attr ? ${name}) then
+      if isInt attr.${name} then
+        assertRange name min max group attr
+      else if isString attr.${name} then
+        let
+          fields = match "([0-9]+)(/([0-9]+))?" attr.${name};

Could this be made to also support the hex notation? These can be really handy when specifying bitmasks, and is supported by systemd

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you authored the thread.Message ID: ***@***.***>
[
{
***@***.***": "http://schema.org",
***@***.***": "EmailMessage",
"potentialAction": {
***@***.***": "ViewAction",
"target": "https://github.com/NixOS/nixpkgs/pull/329262#pullrequestreview-2197851858",
"url": "https://github.com/NixOS/nixpkgs/pull/329262#pullrequestreview-2197851858",
"name": "View Pull Request"
},
"description": "View this Pull Request on GitHub",
"publisher": {
***@***.***": "Organization",
"name": "GitHub",
"url": "https://github.com"
}
}
]
