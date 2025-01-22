From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 03:44:07 +0000
Message-ID: <371082.rc1924651471@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1920164897@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1920164897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1924651471
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -39,5 +37,29 @@ def dropPrefix(path):
> [...]
> +
> +def main():
> +  parser = argparse.ArgumentParser()
> +  parser.add_argument("--num-workers", type=int, default=4, help="Number of worker processes")
> +  args = parser.parse_args()
> +
> +  with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
> +    closures = json.load(f)["closure"]

After some reflection I decided to go the opposite direction here. I think piping these variables through in multiple places increases complexity/LOC without adding clarity. This Python script is very much not a reusable tool, it is meant to run in a specific context, a derivation where these environment variables must exist.

I had initially passed in `--num-workers` as an argument, but that was when I was considering making this explicitly configurable as an argument to the derivation. In my latest commit, we read that from the `NIX_BUILD_CORES` environment variable directly. (This also avoids the hard-to-read bash-ism you commented on.)
