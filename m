From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n-m3u8dl-re: init at 0.3.0-beta
Date: Mon, 24 Feb 2025 07:17:55 +0000
Message-ID: <384692.rc1967125976@nixpkgs.nixlore.dev>
In-Reply-To: <384692.patch.16957e130a20@nixpkgs.nixlore.dev>
References: <384692@nixpkgs.nixlore.dev> <384692.patch.16957e130a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384692#discussion_r1967125976
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n-/n-m3u8dl-re/reverse-arr.patch b/pkgs/by-name/n-/n-m3u8dl-re/reverse-arr.patch
> @@ -0,0 +1,42 @@
> [...]
> ++++ b/src/N_m3u8DL-RE.Common/Entity/WebVttSub.cs
> +@@ -201,7 +201,8 @@ public partial class WebVttSub
> +             time += Convert.ToInt32(parts.Last().PadRight(3, '0'));
> +             str = parts.First();
> +         }
> +-        var t = str.Split(':').Reverse().ToList();
> ++        var t = str.Split(':').ToList();
> ++        t.Reverse();

I'm not familiar with c# but as per msft dotnet 9.0 docs, [array.Reverse](https://learn.microsoft.com/en-us/dotnet/api/system.array.reverse?view=net-9.0#system-array-reverse(system-array)) is void, so this is the correct way to call it. (same with 8.0)

Edit: this is [list.Reverse](https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.list-1.reverse?view=net-9.0#system-collections-generic-list-1-reverse) but that too is a `public void` function.
