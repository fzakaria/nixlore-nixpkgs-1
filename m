From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Sun, 13 Jul 2025 19:43:29 +0000
Message-ID: <423311.c3067264849@nixpkgs.nixlore.dev>
In-Reply-To: <423311@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#issuecomment-3067264849
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why, but something in that test suite is removing the HOME variable that the hook sets:
```
    @pytest.mark.vcr
    def test_prompt():
        """Test basic prompt functionality"""
        import os
>       print(os.environ['HOME'])

tests/test_github_copilot.py:39:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = environ({'GH_COPILOT_TOKEN': '', 'GITHUB_COPILOT_TOKEN': '', 'PYTEST_CURRENT_TEST': 'tests/test_github_copilot.py::test_prompt (call)'})
key = 'HOME'

>   ???
E   KeyError: 'HOME'

<frozen os>:716: KeyError
```
