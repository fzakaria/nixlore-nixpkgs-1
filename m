From: "SimShady" <SimShady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qiskit: 1.0.1 -> 1.1.1
Date: Sat, 24 Aug 2024 13:21:13 +0000
Message-ID: <322715.c2308394005@nixpkgs.nixlore.dev>
In-Reply-To: <322715@nixpkgs.nixlore.dev>
References: <322715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322715#issuecomment-2308394005
X-GitHub-Login: SimShady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed qiskit with your file. Build ran successfully but when importing qiskit I got the following:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/__init__.py", line 89, in <module>
    from qiskit.circuit import ClassicalRegister
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/circuit/__init__.py", line 1237, in <module>
    from . import library
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/circuit/library/__init__.py", line 494, in <module>
    from .generalized_gates import (
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/circuit/library/generalized_gates/__init__.py", line 22, in <module>
    from .linear_function import LinearFunction
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/circuit/library/generalized_gates/linear_function.py", line 19, in <module>
    from qiskit.synthesis.linear import check_invertible_binary_matrix
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/synthesis/__init__.py", line 126, in <module>
    from .evolution import (
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/synthesis/evolution/__init__.py", line 17, in <module>
    from .product_formula import ProductFormula
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/synthesis/evolution/product_formula.py", line 20, in <module>
    from qiskit.quantum_info import SparsePauliOp, Pauli
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/__init__.py", line 116, in <module>
    from .analysis import hellinger_distance, hellinger_fidelity, Z2Symmetries
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/analysis/__init__.py", line 17, in <module>
    from .z2_symmetries import Z2Symmetries
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/analysis/z2_symmetries.py", line 26, in <module>
    from ..operators import Pauli, SparsePauliOp
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/operators/__init__.py", line 18, in <module>
    from .measures import average_gate_fidelity, diamond_norm, gate_error, process_fidelity
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/operators/measures.py", line 27, in <module>
    from qiskit.quantum_info.states.densitymatrix import DensityMatrix
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/states/__init__.py", line 16, in <module>
    from .statevector import Statevector
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/states/statevector.py", line 28, in <module>
    from qiskit.quantum_info.states.quantum_state import QuantumState
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/quantum_info/states/quantum_state.py", line 27, in <module>
    from qiskit.result.counts import Counts
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/result/__init__.py", line 62, in <module>
    from .result import Result
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/result/result.py", line 19, in <module>
    from qiskit.pulse.schedule import Schedule
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/pulse/__init__.py", line 65, in <module>
    from qiskit.pulse.builder import (
  File "/nix/store/nbzg7zipxa3g325ivhjnb5zs2wdkhjs4-python3-3.11.9-env/lib/python3.11/site-packages/qiskit/pulse/builder.py", line 445, in <module>
    from typing_extensions import Unpack
ModuleNotFoundError: No module named 'typing_extensions'
```
Adding `typing-extensions` to the dependencies fixes the issue
