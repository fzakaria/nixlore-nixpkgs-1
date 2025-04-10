From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Thu, 10 Apr 2025 12:42:16 +0000
Message-ID: <397290.rc2037255570@nixpkgs.nixlore.dev>
In-Reply-To: <397290.rc2037211509@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.rc2037211509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2037255570
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/wheel-deterministic-record.patch b/pkgs/development/python-modules/pydantic-core/wheel-deterministic-record.patch
> @@ -0,0 +1,19 @@
> [...]
> +             buffer
> +                 .write_all(format!("{filename},sha256={hash},{len}\n").as_bytes())
> +@@ -389,6 +391,7 @@
> +         let record_filename = self.record_file.to_str().unwrap().replace('\\', "/");
> +         debug!("Adding {}", record_filename);
> +         self.zip.start_file(&record_filename, options)?;
> ++        // self.record.sort_by(|(a, _, _), (b, _, _)| a.cmp(b));
> +         for (filename, hash, len) in self.record {

Ah okay! I've applied the patch directly to maturin now, running the build to be sure everything works. I'll update this pr once it's good
