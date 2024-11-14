From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document commonly used fetchgit flags
Date: Thu, 14 Nov 2024 19:29:08 +0000
Message-ID: <355685.c2477243830@nixpkgs.nixlore.dev>
In-Reply-To: <355685@nixpkgs.nixlore.dev>
References: <355685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355685#issuecomment-2477243830
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks a lot nicer now, thanks!

         <h2 id="fetchgit" class="title" style="clear: both">`fetchgit`    <#fetchgit></h2>   Used with Git. Expects `url` to a Git repo, `rev`, and `hash`. `rev` in this case can be full the git commit id (SHA1 hash) or a tag name like `refs/tags/v1.0`.Additionally, the following optional arguments can be given:<dl class="variablelist"><dt>*`fetchSubmodules`* (Boolean)</dt><dd>Whether to also fetch the submodules of a repository.</dd><dt>*`fetchLFS`* (Boolean)</dt><dd>Whether to fetch LFS objects.</dd><dt>*`postFetch`* (String)</dt><dd>Shell code executed after the file has been fetched successfully.
This can do things like check or transform the file.</dd><dt>*`leaveDotGit`* (Boolean)</dt><dd>Whether the `.git` directory of the clone should *not* be removed after checkout.Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.</dd><dt>*`deepClone`* (Boolean)</dt><dd>Clone the entire repository as opposing to just creating a shallow clone.
This implies `leaveDotGit`.</dd><dt>*`sparseCheckout`* (List of String)</dt><dd>Prevent git from fetching unnecessary blobs from server.
This is useful if only parts of the repository are needed.**Example&nbsp;268.&nbsp;Use `sparseCheckout` to only include some directories:**
<pre>`{ stdenv, fetchgit }:

stdenv.mkDerivation {
  name = "hello";
  src = fetchgit {
    url = "https://...";
    sparseCheckout = [
      "directory/to/be/included"
      "another/directory"
    ];
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
}
`</pre><br class="example-break">See git sparse-checkout <https://git-scm.com/docs/git-sparse-checkout> for more information.</dd></dl>Some additional parameters for niche use-cases can be found listed in the function parameters in the declaration of `fetchgit`: `pkgs/build-support/fetchgit/default.nix`.
Future parameters additions might also happen without immediately being documented here.

(The example is formatted properly in the actual manual.)
