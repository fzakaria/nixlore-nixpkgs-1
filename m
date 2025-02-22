From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Stirling 0.33.1 -> 0.43.1 and minor improvments
Date: Sat, 22 Feb 2025 03:12:27 +0000
Message-ID: <380655.rc1966411025@nixpkgs.nixlore.dev>
In-Reply-To: <380655.patch.e2d71006be5b@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev> <380655.patch.e2d71006be5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655#discussion_r1966411025
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -110,7 +130,13 @@ in
>          RestrictRealtime = true;
>          SystemCallArchitectures = "native";
>          SystemCallFilter = [

Can you explain more about the change in the `SystemCallFilter`? Specifying `SystemCallFilter` as a list is different from using space-separated value, and it means that the following occurrences will add or delete the listed system calls from the previous set of the filtered system calls.

(See more at https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#System%20Call%20Filtering)
