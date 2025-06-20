From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Fri, 20 Jun 2025 06:29:32 +0000
Message-ID: <390624.c2989938884@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#issuecomment-2989938884
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, streamlayeredimage works in combination with skopeo, you dont need to write the tar to the store:

```
      ${script-from-streamlayeredimage} | ${pkgs.skopeo}/bin/skopeo \
        --insecure-policy copy --dest-precompute-digests \
        ${compressionOpts} \
        docker-archive:/dev/stdin \
        docker://xxxxxxxx
```
