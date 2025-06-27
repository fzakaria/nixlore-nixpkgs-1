From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Fri, 27 Jun 2025 02:46:09 +0000
Message-ID: <418303.rc2170608692@nixpkgs.nixlore.dev>
In-Reply-To: <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev> <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#discussion_r2170608692
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/build-gateware.sh b/pkgs/development/python-modules/cynthion/build-gateware.sh
> @@ -0,0 +1,62 @@
> [...]
> +        mkdir -p "$platform_folder"
> +        for j in "${!bitstreams[@]}"; do
> +            k=$((i*${#bitstreams[@]}+j))
> +            bitstream="${bitstreams[j]}"
> +
> +            export LUNA_PLATFORM="cynthion.gateware.platform:${platform}"
> +            out_path="${platform_folder}/${bitstream}.bit"
> +            python -m cynthion.gateware.${bitstream}.top --output "${out_path}" &

Instead of all the waiting logic reliant on understanding the math on the indices, is it possible to gather all the desired invocations in a list and run it at the end with i.e. `parallel`? Or maybe construct a makefile? (`printf 'target_%s:\n\tLUNA_PLATFORM=%q python -m %q --output %q\n" "$platform_folder/$bitstream.bit" "$bitstream" "$module" "$output"` might be a good start)
