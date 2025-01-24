From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pegen
Date: Fri, 24 Jan 2025 10:10:26 +0000
Message-ID: <376350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376350
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

    nix-build '<nixpkgs>' -A python313Packages.pegen

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/285877651

### Relevant log output
```console
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/parser_generator.py:36: GrammarError
_____ ERROR at setup of test_generic_class_statement[class A[T]:\n\tpass] ______

    @pytest.fixture(scope="session")
    def python_parser_cls():
        grammar_path = Path(__file__).parent.parent.parent / "data/python.gram"
        grammar = build_parser(grammar_path)[0]
        source_path = str(Path(__file__).parent / "parser_cache" / "py_parser.py")
>       parser_cls = generate_parser(grammar, source_path, "PythonParser")

tests/python_parser/conftest.py:14: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/utils.py:34: in generate_parser
    genr = PythonParserGenerator(grammar, out)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/python_generator.py:239: in __init__
    super().__init__(grammar, tokens, file)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/parser_generator.py:56: in __init__
    checker.visit(rule)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:39: in generic_visit
    self.visit(value, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:37: in generic_visit
    self.visit(item, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:37: in generic_visit
    self.visit(item, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/parser_generator.py:41: in visit_NamedItem
    self.visit(node.item)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:39: in generic_visit
    self.visit(value, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:37: in generic_visit
    self.visit(item, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:37: in generic_visit
    self.visit(item, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/parser_generator.py:41: in visit_NamedItem
    self.visit(node.item)
/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/grammar.py:30: in visit
    return visitor(node, *args, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <pegen.parser_generator.RuleCheckingVisitor object at 0x7ffff5e83250>
node = NameLeaf('ASYNC')

    def visit_NameLeaf(self, node: NameLeaf) -> None:
        if node.value not in self.rules and node.value not in self.tokens:
            # TODO: Add line/col info to (leaf) nodes
>           raise GrammarError(f"Dangling reference to rule {node.value!r}")
E           pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'

/nix/store/x33bh33qqy00lp7a8dskdkwb5h35lfrq-python3.13-pegen-0.3.0/lib/python3.13/site-packages/pegen/parser_generator.py:36: GrammarError
=============================== warnings summary ===============================
tests/test_pegen.py::test_python_expr
tests/test_pegen.py::test_locations_in_alt_action_and_group
  <string>:29: DeprecationWarning: Expression.__init__ got an unexpected keyword argument 'lineno'. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.

tests/test_pegen.py::test_python_expr
tests/test_pegen.py::test_locations_in_alt_action_and_group
  <string>:29: DeprecationWarning: Expression.__init__ got an unexpected keyword argument 'col_offset'. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.

tests/test_pegen.py::test_python_expr
tests/test_pegen.py::test_locations_in_alt_action_and_group
  <string>:29: DeprecationWarning: Expression.__init__ got an unexpected keyword argument 'end_lineno'. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.

tests/test_pegen.py::test_python_expr
tests/test_pegen.py::test_locations_in_alt_action_and_group
  <string>:29: DeprecationWarning: Expression.__init__ got an unexpected keyword argument 'end_col_offset'. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/python_parser/test_ast_parsing.py::test_parser[advanced_decorators.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[assignment.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[async.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[call.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[comprehensions.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[expressions.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[fstrings.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[function_def.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[imports.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[lambdas.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[multi_statement_per_line.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[no_newline_at_end_of_file.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[no_newline_at_end_of_file_with_comment.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[pattern_matching.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[simple_decorators.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[statements.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[try_except_group.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[type_params.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_ast_parsing.py::test_parser[with_statement_multi_items.py] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[f'a = {}'-valid expression required before '}'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[f'a = {=}'-expression required before '='-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[f'a = {!}'-expression required before '!'-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[f'a = {:}'-expression required before ':'-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[f'a = {a=d}'-expecting '!', or ':', or '}'-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[f'a = { 1 + }'-f-string: expecting '=', or '!', or ':', or '}'-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_str[(\n\t'b'\n\tf'a = { 1 + }'\n)-f-string: expecting '=', or '!', or ':', or '}'-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[(a 1)-invalid syntax. Perhaps you forgot a comma?-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[2 if 4-expected 'else' after 'if' expression-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[(a 1 if b else 2)-invalid syntax. Perhaps you forgot a comma?-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[(a lambda: 1)-invalid syntax. Perhaps you forgot a comma?-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[(a b)-invalid syntax. Perhaps you forgot a comma?-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[print 1-Missing parentheses in call to 'print'-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[exec 1-Missing parentheses in call to 'exec'-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[a if b-expected 'else' after 'if' expression-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_expression[c = a if b:-invalid syntax-start8-end8] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[global a, 1-invalid syntax-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[nonlocal a, 1-invalid syntax-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[yield raise-invalid syntax-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[assert raise-invalid syntax-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[return def-invalid syntax-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[raise def-invalid syntax-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[del raise-invalid syntax-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[if raise:\n\tpass-invalid syntax-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[@raise\ndef f():\n\tpass-invalid syntax-start8-end8] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_statements[a: int = raise-invalid syntax-start9-end9] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments['a' = 1-cannot assign to literal-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[1 = 1-cannot assign to literal-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[True = 1-cannot assign to True-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[False = 1-cannot assign to False-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[... = 1-cannot assign to ellipsis-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[None = 1-cannot assign to None-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[(a, b) : int = (1, 2)-only single target (not tuple) can be annotated-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[[a, b] : int = [1, 2]-only single target (not list) can be annotated-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[([a, b]) : int = (1, 2)-only single target (not list) can be annotated-start8-end8] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[a, b: int, int = 1, 2-only single target (not tuple) can be annotated-start9-end9] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[{a, b} : set-illegal target for annotation-start10-end10] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[a + 1 = 2-cannot assign to expression-start11-end11] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[[i for i in range(2)] = 2-cannot assign to list comprehension-start12-end12] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[yield a = 1-assignment to yield expression not possible-start13-end13] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[a = yield b = 1-assignment to yield expression not possible-start14-end14] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[a + 1 += 1-'expression' is an illegal expression for augmented assignment-start15-end15] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[a + 1 += yield-'expression' is an illegal expression for augmented assignment-start16-end16] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[[i for i in range(2)] += 1-'list comprehension' is an illegal expression for augmented assignment-start17-end17] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_assignments[a += raise-invalid syntax-start18-end18] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_del_statements[del [i for i in range(2)]-cannot delete list comprehension-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_del_statements[del a + 1-cannot delete expression-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[(*a for a in enumerate(range(5)))-iterable unpacking cannot be used in comprehension-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[[*a for a in enumerate(range(5))]-iterable unpacking cannot be used in comprehension-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[{*a for a in enumerate(range(5))}-iterable unpacking cannot be used in comprehension-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[[a, a for a in range(5)]-did you forget parentheses around the comprehension target?-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[[a, a for a in range(5)]-did you forget parentheses around the comprehension target?-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[[a,  for a in range(5)]-did you forget parentheses around the comprehension target?-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[[a,  for a in range(5)]-did you forget parentheses around the comprehension target?-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[{**a for a in [{1: 2}]}-dict unpacking cannot be used in dict comprehension-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[(a for a in raise)-invalid syntax-start8-end8] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_comprehension[(a async for a in raise)-invalid syntax-start9-end9] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def f(a=1, b):\n\tpass-parameter without a default follows parameter with a default-start0-end0-py_version0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def f(a=1, /, b):\n\tpass-parameter without a default follows parameter with a default-start1-end1-py_version1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def f(x, (y, z), w):\n\tpass-parameters cannot be parenthesized-start2-end2-py_version2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def f((x, y, z, w)):\n\tpass-parameters cannot be parenthesized-start3-end3-py_version3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def f(x, (y, z, w)):\n\tpass-parameters cannot be parenthesized-start4-end4-py_version4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def f((x, y, z), w):\n\tpass-parameters cannot be parenthesized-start5-end5-py_version5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(/,a,b=,c):\n\tpass-at least one argument must precede /-start6-end6-py_version6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,/,/,b,c):\n\tpass-/ may appear only once-start7-end7-py_version7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,/,a1,/,b,c):\n\tpass-/ may appear only once-start8-end8-py_version8] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a=1,/,/,*b,/,c):\n\tpass-/ may appear only once-start9-end9-py_version9] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,/,a1=1,/,b,c):\n\tpass-/ may appear only once-start10-end10-py_version10] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*b,c,/,d,e):\n\tpass-/ must be ahead of *-start11-end11-py_version11] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a=1,*b,c=3,/,d,e):\n\tpass-/ must be ahead of *-start12-end12-py_version12] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*b=3,c):\n\tpass-var-positional argument cannot have default value-start13-end13-py_version13] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*b: int=,c):\n\tpass-var-positional argument cannot have default value-start14-end14-py_version14] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,**b=3):\n\tpass-var-keyword argument cannot have default value-start15-end15-py_version15] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,**b: int=3):\n\tpass-var-keyword argument cannot have default value-start16-end16-py_version16] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*a, b, **c, d):\n\tpass-arguments cannot follow var-keyword argument-start17-end17-py_version17] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*a, b, **c, d=4):\n\tpass-arguments cannot follow var-keyword argument-start18-end18-py_version18] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*a, b, **c, *d):\n\tpass-arguments cannot follow var-keyword argument-start19-end19-py_version19] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*a, b, **c, **d):\n\tpass-arguments cannot follow var-keyword argument-start20-end20-py_version20] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a=1,/,**b,/,c):\n\tpass-arguments cannot follow var-keyword argument-start21-end21-py_version21] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(*b,*d):\n\tpass-* argument may appear only once-start22-end22-py_version22] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,*b,c,*d,*e,c):\n\tpass-* argument may appear only once-start23-end23-py_version23] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,b,/,c,*b,c,*d,*e,c):\n\tpass-* argument may appear only once-start24-end24-py_version24] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,b,/,c,*b,c,*d,**e):\n\tpass-* argument may appear only once-start25-end25-py_version25] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a=1,/*,b,c):\n\tpass-expected comma between / and *-start26-end26-py_version26] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a=1,d=,c):\n\tpasss-expected default value expression-start27-end27-py_version27] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,d=,c):\n\tpass-expected default value expression-start28-end28-py_version28] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[def foo(a,d: int=,c):\n\tpass-expected default value expression-start29-end29-py_version29] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda x=1, y: x-parameter without a default follows parameter with a default-start30-end30-py_version30] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda x=1, /, y: x-parameter without a default follows parameter with a default-start31-end31-py_version31] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda x, (y, z), w: None-parameters cannot be parenthesized-start32-end32-py_version32] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda (x, y, z, w): None-parameters cannot be parenthesized-start33-end33-py_version33] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda x, (y, z, w): None-parameters cannot be parenthesized-start34-end34-py_version34] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda (x, y, z), w: None-parameters cannot be parenthesized-start35-end35-py_version35] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda /,a,b,c: None-at least one argument must precede /-start36-end36-py_version36] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,/,/,b,c: None-/ may appear only once-start37-end37-py_version37] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,/,a1,/,b,c: None-/ may appear only once-start38-end38-py_version38] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a=1,/,/,*b,/,c: None-/ may appear only once-start39-end39-py_version39] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,/,a1=1,/,b,c: None-/ may appear only once-start40-end40-py_version40] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,*b,c,/,d,e: None-/ must be ahead of *-start41-end41-py_version41] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a=1,*b,c=3,/,d,e: None-/ must be ahead of *-start42-end42-py_version42] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a=1,/*,b,c: None-expected comma between / and *-start43-end43-py_version43] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,*b=3,c: None-var-positional argument cannot have default value-start44-end44-py_version44] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,**b=3: None-var-keyword argument cannot have default value-start45-end45-py_version45] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a, *a, b, **c, d: None-arguments cannot follow var-keyword argument-start46-end46-py_version46] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,*a, b, **c, d=4: None-arguments cannot follow var-keyword argument-start47-end47-py_version47] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,*a, b, **c, *d: None-arguments cannot follow var-keyword argument-start48-end48-py_version48] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,*a, b, **c, **d: None-arguments cannot follow var-keyword argument-start49-end49-py_version49] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a=1,/,**b,/,c: None-arguments cannot follow var-keyword argument-start50-end50-py_version50] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda *b,*d: None-* argument may appear only once-start51-end51-py_version51] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,*b,c,*d,*e,c: None-* argument may appear only once-start52-end52-py_version52] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,b,/,c,*b,c,*d,*e,c: None-* argument may appear only once-start53-end53-py_version53] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,b,/,c,*b,c,*d,**e: None-* argument may appear only once-start54-end54-py_version54] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a=1,d=,c: None-expected default value expression-start55-end55-py_version55] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_parameters[lambda a,d=,c: None-expected default value expression-start56-end56-py_version56] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_star_etc[def f(a, *):\n\tpass-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_star_etc[def f(a, *,):\n\tpass-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_star_etc[def f(a, *, **):\n\tpass-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_star_etc[lambda a, *: a-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_star_etc[lambda a, *, **:a-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_item[with open(a) as {b: 1}:\n\tpass-cannot assign to dict-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_item[with open(a) as {b}:\n\tpass-cannot assign to set-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_item[with open(a) as 1:\n\tpass-cannot assign to literal-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_target[for {a} in [[1]]:\n\tpass-cannot assign to set display-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_target[async for (a := i)-cannot assign to named expression-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_named_expression[a = (1+1 := 2)-cannot use assignment expressions with expression-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_named_expression[a := raise-invalid syntax-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_group[a = (*b)-cannot use starred expression here-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_group[a = (**b)-cannot use double starred expression here-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_import_from_as_names[from a import b,-trailing comma not allowed without surrounding parentheses-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_import_from_as_names[from a import b, and 3-invalid syntax-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_import_from_as_names[from a import raise-invalid syntax-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_import_from_as_names[import a from b-'from ... import ...'-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_stmt[with open(a) as f, b as d:\npass-IndentationError-expected an indented block after 'with' statement on line 1-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_stmt[\nasync with (open(a) as f, b as d):\npass-IndentationError-expected an indented block after 'with' statement on line 2-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_stmt[with open(a) as f, b as d\npass-SyntaxError-expected ':'-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_with_stmt[\nasync with (open(a) as f, b as d)\npass-SyntaxError-expected ':'-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_try_stmt[try:\npass-IndentationError-expected an indented block after 'try' statement on line 1-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_try_stmt[try\n\tpass-SyntaxError-expected ':'-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_try_stmt[try:\n\tpass\na = 1-SyntaxError-expected 'except' or 'finally' block-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept:\npass-SyntaxError-expected an indented block after 'except' statement on line 3-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept Exception:\npass-IndentationError-expected an indented block after 'except' statement on line 3-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept Exception as e:\npass-IndentationError-expected an indented block after 'except' statement on line 3-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept* Exception as e:\npass-IndentationError-expected an indented block after 'except*' statement on line 3-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept ValueError, IndexError as e:-SyntaxError-multiple exception types must be parenthesized-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept* ValueError, IndexError as e:-SyntaxError-multiple exception types must be parenthesized-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept ValueError, IndexError:-SyntaxError-multiple exception types must be parenthesized-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept ValueError, IndexError,:-SyntaxError-multiple exception types must be parenthesized-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept ValueError, IndexError, a=1:-SyntaxError-invalid syntax-start8-end8] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept Exception\npass-SyntaxError-expected ':'-start9-end9] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept Exception as e\npass-SyntaxError-expected ':'-start10-end10] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept\npass-SyntaxError-expected ':'-start11-end11] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept*:\n\tpass-SyntaxError-expected one or more exception types-start12-end12] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept* ValueError as e:\n\tpass\nexcept:\n\tpass-SyntaxError-cannot have both 'except' and 'except*'-start13-end13] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_except_stmt[try:\n\tpass\nexcept ValueError as e:\n\tpass\nexcept* TypeError:\n\tpass-SyntaxError-cannot have both 'except' and 'except*'-start14-end14] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_finally_stmt[try:\n\tpass\nfinally:\npass-IndentationError-expected an indented block after 'finally' statement on line 3-start0-stop0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_finally_stmt[try:\n\tpass\nexcept Exception:\n\tpass\nfinally:\npass-IndentationError-expected an indented block after 'finally' statement on line 5-start1-stop1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_match_stmt[match a\n\tpass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_match_stmt[match a:\npass-IndentationError-expected an indented block after 'match' statement on line 1-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_stmt[match a:\n\tcase 1\n\t\tpass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_stmt[match a:\n\tcase 1:\n\tpass-IndentationError-expected an indented block after 'case' statement on line 2-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match a:\n\tcase 1 as _:\n\t\tpass-SyntaxError-cannot use '_' as a target-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match a:\n\tcase 1 as 1+1:\n\t\tpass-SyntaxError-invalid pattern target-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match a:\n\tcase Foo(z=1, y=2, x):\n\t\tpass-SyntaxError-positional patterns follow keyword patterns-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match a:\n\tcase Foo(a, z=1, y=2, x):\n\t\tpass-SyntaxError-positional patterns follow keyword patterns-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match a:\n\tcase Foo(z=1, x, y=2):\n\t\tpass-SyntaxError-positional patterns follow keyword patterns-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match a:\n\tcase Foo(a=b, c, d=e, f, g=h, i, j=k, ...):\n\t\tpass-SyntaxError-positional patterns follow keyword patterns-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match x:\n\tcase -1j + 1j:\n\t\tpass-SyntaxError-real number required in complex literal-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_case_pattern[match x:\n\tcase -1 + 1:\n\t\tpass-SyntaxError-imaginary number required in complex literal-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_if_stmt[if a\n\tpass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_if_stmt[if a:\npass-IndentationError-expected an indented block after 'if' statement on line 1-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_elif_stmt[if a:\n\tpass\nelif a\n\tpass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_elif_stmt[if a:\n\tpass\nelif b:\npass-IndentationError-expected an indented block after 'elif' statement on line 3-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_else_stmt[if a:\n\tpass\nelse\n\tpass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_else_stmt[if a:\n\tpass\nelse:\npass-IndentationError-expected an indented block after 'else' statement on line 3-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_while_stmt[while a\n\tpass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_while_stmt[while a:\npass-IndentationError-expected an indented block after 'while' statement on line 1-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_stmt[for a in range(10)\npass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_stmt[for a in range(10):\npass-IndentationError-expected an indented block after 'for' statement on line 1-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_stmt[async for a in range(10):\npass-IndentationError-expected an indented block after 'for' statement on line 1-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_stmt[for a in raise:\npass-SyntaxError-invalid syntax-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_for_stmt[async for a in raise:\npass-SyntaxError-invalid syntax-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_class_stmt[class A\npass-SyntaxError-expected ':'-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_class_stmt[class A:\npass-IndentationError-expected an indented block after class definition on line 1-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_class_stmt[class A(object):\npass-IndentationError-expected an indented block after class definition on line 1-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_class_stmt[class A[T]:\npass-IndentationError-expected an indented block after class definition on line 1-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_class_stmt[class A[T](object):\npass-IndentationError-expected an indented block after class definition on line 1-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{a: 1, b}-SyntaxError-':' expected after dictionary key-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{a: 1, c: 2, b}-SyntaxError-':' expected after dictionary key-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{a: 1, b:}-SyntaxError-expression expected after dictionary key and ':'-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{c: 1, a: *b}-SyntaxError-cannot use a starred expression in a dictionary value-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{b:}-SyntaxError-expression expected after dictionary key and ':'-start4-end4] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{b:, c}-SyntaxError-expression expected after dictionary key and ':'-start5-end5] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{a: *b}-SyntaxError-cannot use a starred expression in a dictionary value-start6-end6] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_invalid_dict_key_value[{**c, a: *b}-SyntaxError-cannot use a starred expression in a dictionary value-start7-end7] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_type_params[def f[*T: (int, float)]():\n\tpass-SyntaxError-cannot use constraints with TypeVarTuple-start0-end0] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_type_params[def f[*T: int]():\n\tpass-SyntaxError-cannot use bound with TypeVarTuple-start1-end1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_type_params[def f[**T: (int,)]():\n\tpass-SyntaxError-cannot use constraints with ParamSpec-start2-end2] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_type_params[def f[**T: int]():\n\tpass-SyntaxError-cannot use bound with ParamSpec-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_mat_mult[a @ b] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_mat_mult[a @= b] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_await - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_async[async def f():\n    pass-Async functions are] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_async[async with a:\n    pass-Async with statements are] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_async[async for a in b:\n    pass-Async for loops are] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_async_comprehension - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_variable_annotation[a: int = 1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_variable_annotation[(a): int ] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_pos_only_args[def f(a,/):\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_pos_only_args[def f(a=1,/):\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_assignment_operator[a := 1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_decorators[@f[1]\ndef f():\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_parenthesized_with_items[with (a, b):\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_match_statement[match a:\n\tcase 1:\n\t\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_match_statement[match a] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_match_statement[match a:\ncase b] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_exceptgroup_statement[try:\n\ta = 1\nexcept *ValueError:\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_type_params_statement[type T = int] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_type_params_statement[type T[U] = tuple[U]] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_function_statement[def f[T]():\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_function_statement[async def f[T]():\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_class_statement[class A[T]:\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
========= 139 passed, 22 deselected, 8 warnings, 240 errors in 16.16s ==========
error: builder for '/nix/store/1amlpxpb6x25x570kys6z46z42d7mn68-python3.13-pegen-0.3.0.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR tests/python_parser/test_syntax_error_handling.py::test_syntax_error_in_type_params[def f[**T: int]():\n\tpass-SyntaxError-cannot use bound with ParamSpec-start3-end3] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_mat_mult[a @ b] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_mat_mult[a @= b] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_await - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_async[async def f():\n    pass-Async functions are] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_async[async with a:\n    pass-Async with statements are] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_async[async for a in b:\n    pass-Async for loops are] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_async_comprehension - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_variable_annotation[a: int = 1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_variable_annotation[(a): int ] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_pos_only_args[def f(a,/):\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_pos_only_args[def f(a=1,/):\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_assignment_operator[a := 1] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_decorators[@f[1]\ndef f():\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_parenthesized_with_items[with (a, b):\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_match_statement[match a:\n\tcase 1:\n\t\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_match_statement[match a] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_match_statement[match a:\ncase b] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_exceptgroup_statement[try:\n\ta = 1\nexcept *ValueError:\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_type_params_statement[type T = int] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_type_params_statement[type T[U] = tuple[U]] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_function_statement[def f[T]():\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_function_statement[async def f[T]():\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ERROR tests/python_parser/test_unsupported_syntax.py::test_generic_class_statement[class A[T]:\n\tpass] - pegen.grammar.GrammarError: Dangling reference to rule 'ASYNC'
       > ========= 139 passed, 22 deselected, 8 warnings, 240 errors in 16.16s ==========
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0-rc6, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`

nixpkgs 9e4d5190a9482a1fb9d18adf0bdb83c6e506eaab

### Notify maintainers

@fabaff
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376350
