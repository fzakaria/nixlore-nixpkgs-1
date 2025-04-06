From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posting: 2.6.0 -> 2.7.0
Date: Sun, 06 Apr 2025 13:38:23 +0000
Message-ID: <395888.r2745147413@nixpkgs.nixlore.dev>
In-Reply-To: <395888@nixpkgs.nixlore.dev>
References: <395888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395888#pullrequestreview-2745147413
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`posting` will not run.

```log
$ /nix/store/bbjazf7mxmi2l22f0sh9vwly9ab8csqf-posting-2.6.0/bin/posting       
╭──────────────────────────────────────────────────────────── Traceback (most recent call last) ────────────────────────────────────────────────────────────╮
│ /nix/store/7napm338gc27g5s06shg2rza0l3z6if6-python3.12-textual-autocomplete-4.0.0a0/lib/python3.12/site-packages/textual_autocomplete/_autocomplete2.py:2 │
│ 40 in on_mount                                                                                                                                            │
│                                                                                                                                                           │
│   237 │   │   │   lambda _event: self._align_to_target(),  # type: ignore                      ╭─────────── locals ────────────╮                          │
│   238 │   │   )                                                                                │ self = VariableAutoComplete() │                          │
│   239 │   │   self._subscribe_to_target()                                                      ╰───────────────────────────────╯                          │
│ ❱ 240 │   │   self._handle_target_update()                                                                                                                │
│   241 │                                                                                                                                                   │
│   242 │   def _patch_on_event(self) -> None:                                                                                                              │
│   243 │   │   target = self.target                                                                                                                        │
│                                                                                                                                                           │
│ /nix/store/7napm338gc27g5s06shg2rza0l3z6if6-python3.12-textual-autocomplete-4.0.0a0/lib/python3.12/site-packages/textual_autocomplete/_autocomplete2.py:4 │
│ 67 in _handle_target_update                                                                                                                               │
│                                                                                                                                                           │
│   464 │   │   and rebuild the options in it.                                                   ╭─────────── locals ────────────╮                          │
│   465 │   │   """                                                                              │ self = VariableAutoComplete() │                          │
│   466 │   │   self._target_state = self._get_target_state()                                    ╰───────────────────────────────╯                          │
│ ❱ 467 │   │   search_string = self.get_search_string(self._target_state)                                                                                  │
│   468 │   │                                                                                                                                               │
│   469 │   │   # Determine visibility after the user makes a change in the                                                                                 │
│   470 │   │   # target widget (e.g. typing in a character in the Input).                                                                                  │
│                                                                                                                                                           │
│ /nix/store/bbjazf7mxmi2l22f0sh9vwly9ab8csqf-posting-2.6.0/lib/python3.12/site-packages/posting/widgets/variable_autocomplete.py:85 in get_search_string   │
│                                                                                                                                                           │
│   82 │   │   self.post_completion()                                                                                                                       │
│   83 │                                                                                                                                                    │
│   84 │   def get_search_string(self, target_state: TargetState) -> str:                                                                                   │
│ ❱ 85 │   │   cursor = target_state.cursor_position                                                                                                        │
│   86 │   │   text = target_state.text                                                                                                                     │
│   87 │   │   if is_cursor_within_variable(cursor, text):                                                                                                  │
│   88 │   │   │   variable_at_cursor = get_variable_at_cursor(cursor, text)                                                                                │
│                                                                                                                                                           │
│ ╭────────────────────────────────────── locals ──────────────────────────────────────╮                                                                    │
│ │         self = VariableAutoComplete()                                              │                                                                    │
│ │ target_state = TargetState(text='', selection=Selection(start=(0, 0), end=(0, 0))) │                                                                    │
│ ╰────────────────────────────────────────────────────────────────────────────────────╯                                                                    │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
AttributeError: 'TargetState' object has no attribute 'cursor_position'
```
