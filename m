From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:56:21 +0000
Message-ID: <403591.rc2077029397@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077029397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -295,54 +283,71 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
> [...]
> +    parser.add_argument("--skip-fetch", action="store_true", help="Skip fetching extensions. When this option is set, the script does not fetch extensions from the internet, but checks for name collisions.")
> +    args = parser.parse_args()
> +
> +    if not args.skip_fetch:
> +        # We micro-manage a lot of the serialization process to keep the diffs optimal.
> +        # We generally want most of the attributes of an extension on one line,
> +        # but then each of its supported versions with metadata on a new line.
> +        with open(updater_dir_path / "extensions.json", "w") as out:

Might be cleaner to move it out to a function as well.
