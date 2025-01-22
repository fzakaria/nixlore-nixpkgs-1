From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 13:55:57 +0000
Message-ID: <371082.rc1925365592@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1920164897@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1920164897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1925365592
X-GitHub-Login: philiptaron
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

I think that's probably a good call given the script's rationale.
