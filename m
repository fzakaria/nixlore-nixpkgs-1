From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n-m3u8dl-re: init at 0.3.0-beta
Date: Thu, 27 Feb 2025 12:14:35 +0000
Message-ID: <384692.rc1973463519@nixpkgs.nixlore.dev>
In-Reply-To: <384692.rc1967125976@nixpkgs.nixlore.dev>
References: <384692@nixpkgs.nixlore.dev> <384692.rc1967125976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384692#discussion_r1973463519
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

No, there is no upstream issue or PR for this, I created the patch by hand as I encountered compilation errors.
I'm not sure how it has been working for upstream. As per the docs I linked, it shouldn't compile with both 9.0 and 8.0 sdks, and I don't have time to investigate this :(
