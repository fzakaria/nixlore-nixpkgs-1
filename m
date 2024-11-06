From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPEs in package metadata for better vulnerability tracking
Date: Wed, 06 Nov 2024 14:02:28 +0000
Message-ID: <354012.c2459837280@nixpkgs.nixlore.dev>
In-Reply-To: <354012@nixpkgs.nixlore.dev>
References: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2459837280
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the Implementation section to include how I envision this meta field to be populated over time.

I view my proposal as very low risk and low ecosystem churn because this meta field does not have to be populated instantly but instead can be filled over time. Additionally it is absolutely fine if not all leaf packages contain CPE information. It's more important to get this info right for core packages (like glibc, systemd, openssl, etc.)

In general I favor iterative improvement over finding the best imaginable solution.

> we have another data structure that is not called a CPE but something different and that synthesize a dumber CPE

I'm open to this but this still needs to somehow include weird CPE specific information (most notably their `vendor` field).

@RaitoBezarius do I understand you correctly that you want something like this:

```nix
meta = {
  sbom = {
    cpe = {
      vendor = "systemd_project"
      # Maybe the version or some other field needs to be manipulated for CPEs specifically
      # version = "v${version}"
    };
  };
};
```

And then a tool like bombon can synthesize a CPE from `pname`, `version`, and `meta.sbom.cpe.vendor`?
