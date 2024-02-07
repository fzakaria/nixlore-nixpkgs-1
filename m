From: "blast-hardcheese" <blast-hardcheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Wed, 07 Feb 2024 00:29:24 +0000
Message-ID: <268731.c1931018065@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1931018065
X-GitHub-Login: blast-hardcheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Although, may I ask on what grounds?
> 
> Because it would probably be extra work to make sphinx work with Python 3.8. Feel free to submit a PR. Here's the upstream reference: https://github.com/sphinx-doc/sphinx/blob/master/pyproject.toml#L16

I looked into this and discovered https://github.com/sphinx-doc/sphinx/pull/11511 , which links to the following:

--- 

# Python version support policy

Sphinx supports at all minor versions of Python released in the past 42 months from the anticipated release date with a minimum of 3 minor versions of Python. This policy is derived from NEP 29, a scientific Python domain standard.

For example, a version of Sphinx released in May 2024 would support Python 3.10, 3.11, and 3.12.

This is a summary table with the current policy:

| Date | Python |
| --- | --- |
| 26 Dec 2021 | 3.8+ |
| 14 Apr 2023 | 3.9+ |
| 05 Apr 2024 | 3.10+ |
| 04 Apr 2025 | 3.11+ |

---

The latest version that supported Python 3.8 was [`7.1.2`](https://www.sphinx-doc.org/en/master/changes.html#release-7-1-2-released-aug-02-2023). I could see attempting to combine the latest `nativeBuildInputs` with the sources from 7.1.2 if they remain compatible.
