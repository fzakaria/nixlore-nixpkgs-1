From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n-m3u8dl-re: init at 0.3.0-beta
Date: Wed, 26 Feb 2025 19:41:07 +0000
Message-ID: <384692.rc1972272436@nixpkgs.nixlore.dev>
In-Reply-To: <384692.rc1967125976@nixpkgs.nixlore.dev>
References: <384692@nixpkgs.nixlore.dev> <384692.rc1967125976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384692#discussion_r1972272436
X-GitHub-Login: 9999years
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

Is there an upstream PR for this patch? It might be nice to use a `fetchpatch` to pull that instead of vendoring it (although I'm not 100% confident what the policy for patches in Nixpkgs is).
