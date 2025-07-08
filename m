From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.holidays: 0.75 -> 0.76
Date: Tue, 08 Jul 2025 18:40:09 +0000
Message-ID: <423418.c3049947814@nixpkgs.nixlore.dev>
In-Reply-To: <423418@nixpkgs.nixlore.dev>
References: <423418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423418#issuecomment-3049947814
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423418`
Commit: `9529c044c750e75b62ce51c28a2825bac3394fb6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.workday

  :white_check_mark: 17 packages built:

- calcure
- calcure.dist
- home-assistant-component-tests.holiday
- python312Packages.arelle
- python312Packages.arelle-headless
- python312Packages.arelle-headless.dist
- python312Packages.arelle-headless.doc
- python312Packages.arelle.dist
- python312Packages.arelle.doc
- python312Packages.holidays
- python312Packages.holidays.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.holidays
- python313Packages.holidays.dist
- python313Packages.prophet
- python313Packages.prophet.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.workday
<pre>            years=2025,
        )
        subdiv_aliases = country.get_subdivision_aliases()
>       assert subdiv_aliases["GES"] == [  # codespell:ignore
            "Alsace",
            "Champagne-Ardenne",
            "Lorraine",
        ]
E       KeyError: 'GES'

country    = {datetime.date(2025, 1, 1): "New Year's Day", datetime.date(2025, 4, 21): 'Easter Monday', datetime.date(2025, 6, 9): ... 11, 1): "All Saints' Day", datetime.date(2025, 11, 11): 'Armistice Day', datetime.date(2025, 12, 25): 'Christmas Day'}
subdiv_aliases = {'57': ['Moselle'], '6AE': ['Alsace'], '971': ['GP', 'GUA', 'Guadeloupe'], '972': ['MQ', 'Martinique'], ...}

tests/components/workday/test_init.py:64: KeyError
--------------------------- snapshot report summary ----------------------------
2 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/workday/test_config_flow.py::test_form_province_no_alias - AssertionError: assert {'add_holiday...oliday'], ...} == {'add_holiday...ol...
FAILED tests/components/workday/test_init.py::test_workday_subdiv_aliases - KeyError: 'GES'
========================= 2 failed, 64 passed in 2.17s =========================</pre>
